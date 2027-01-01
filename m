From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: fix build by disabling `pythonMetadataCheckHook`
Date: Fri, 01 Jan 2027 14:46:00 +0000
Message-ID: <609031.c8283510421@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031#issuecomment-8283510421
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy with any solution, I just want to be able to update my systems 🫠 

If https://github.com/NixOS/nixpkgs/pull/609849 lands, it would seem sensible to just set `pythonMetadataCheckName = "unicode"`, but it seems silly to wait for that and leave unicode-paracode broken for an entire staging cycle.

I will push a change to undo the rename and just set `dontCheckPythonMetadata` in a moment...
