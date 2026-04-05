---
title: DeerFlow
emoji: "\U0001F98C"
colorFrom: green
colorTo: blue
sdk: docker
app_port: 7860
suggested_hardware: cpu-basic
---

# DeerFlow - AI Super Agent

DeerFlow is an open-source AI super agent harness that orchestrates sub-agents, persistent memory, and sandboxed execution environments.

## Features

- Multi-step task orchestration with sub-agents
- Persistent memory across conversations
- Web search and browsing capabilities
- File operations and code execution
- 21 built-in skills (deep research, data analysis, etc.)

## Configuration

Set the following secrets in your HF Space settings:

### Required
- `FIREWORKS_API_KEY` - Your Fireworks AI API key

### Optional
- `TAVILY_API_KEY` - For enhanced web search
- `JINA_API_KEY` - For web content fetching

## Credits

Built with [DeerFlow](https://github.com/bytedance/deer-flow) by ByteDance.
