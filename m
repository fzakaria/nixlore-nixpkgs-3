From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AgdaStdlib fails to build on darwin
Date: Mon, 11 May 2020 19:24:16 +0000
Message-ID: <87608.c626907400@nixpkgs.nixlore.dev>
In-Reply-To: <87608@nixpkgs.nixlore.dev>
References: <87608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87608#issuecomment-626907400
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the mismatch between old stdlib (current version is 1.3) and new Agda. Most probably will be fixed by #76653, which is looking close to a merge. The workaround for now is to clone your own version of stdlib at tag v1.3, and use Agda's ordinary library management directly.
