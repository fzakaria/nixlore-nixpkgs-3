From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: ollama-model-loader sometimes fails
Date: Thu, 31 Dec 2026 17:45:22 +0000
Message-ID: <552033.c8261322002@nixpkgs.nixlore.dev>
In-Reply-To: <552033@nixpkgs.nixlore.dev>
References: <552033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552033#issuecomment-8261322002
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information would make this more reasonable to look into:

- Does a non-empty loadModels have different results?
- Logs after failure: `journalctl -u ollama-model-loader`
