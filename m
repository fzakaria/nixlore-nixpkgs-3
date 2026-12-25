From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.gradio
Date: Fri, 25 Dec 2026 21:54:09 +0000
Message-ID: <607331.c8077313927@nixpkgs.nixlore.dev>
In-Reply-To: <607331@nixpkgs.nixlore.dev>
References: <607331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607331#issuecomment-8077313927
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if it wasn’t clear, the patch in description is just to easily repro build the drv. The actual build failure is the failing test in the log. It should still be possible (and was until recent staging merge) to use gradio as part of a leaf application that depends on mcp_1 only.
