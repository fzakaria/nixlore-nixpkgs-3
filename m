From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: fix build by disabling `pythonMetadataCheckHook`
Date: Fri, 01 Jan 2027 14:34:07 +0000
Message-ID: <609031.c8283293476@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031#issuecomment-8283293476
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101143407.XeCoSWam4ls1MhQSnr1NzQ0MLrX__MEkiYuaPQ31UfU@z>

Should we really rename this? We might want to set `dontCheckPythonMetadata` instead.
