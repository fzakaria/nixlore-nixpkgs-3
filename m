From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zwave-js-server
Date: Tue, 29 Dec 2026 20:06:08 +0000
Message-ID: <608629.c8198302398@nixpkgs.nixlore.dev>
In-Reply-To: <608629@nixpkgs.nixlore.dev>
References: <608629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608629#issuecomment-8198302398
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some LLM help, looks like a node 26 incompatibility with yargs; I think upstream yargs fixed this wit 17.7.3 here: https://github.com/yargs/yargs/pull/2514 but zwave-js-server is [still pinned to 17.7.2](https://github.com/zwave-js/zwave-js-server/blob/8bf4a1efac0423f4c266b92c3a77e5c62cbf3e1f/package-lock.json#L4617).
