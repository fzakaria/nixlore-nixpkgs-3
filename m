From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: fix build by disabling `pythonMetadataCheckHook`
Date: Sat, 02 Jan 2027 13:31:42 +0000
Message-ID: <609031.c8307975688@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031#issuecomment-8307975688
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we really rename this? We might want to set `dontCheckPythonMetadata` instead.

The text at the top of #608011 suggests, at least to me, that renaming is preferable, and setting `dontCheckPythonMetadata` should only be a last resort.
