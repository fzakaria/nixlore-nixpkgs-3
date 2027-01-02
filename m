From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: fix build by disabling `pythonMetadataCheckHook`
Date: Sat, 02 Jan 2027 15:02:14 +0000
Message-ID: <609031.c8309679620@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031#issuecomment-8309679620
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renaming involves churn for every user of the package, using `dontCheckPythonMetadata` involves churn for only the one person who has to remember to replace it with a more fine-grained flag in the future, imo
