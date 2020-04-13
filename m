From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: add direnv as service dependency
Date: Mon, 13 Apr 2020 17:38:03 +0000
Message-ID: <85144.c613006072@nixpkgs.nixlore.dev>
In-Reply-To: <85144@nixpkgs.nixlore.dev>
References: <85144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85144#issuecomment-613006072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to agree with @doronbehar , although the application has support for direnv, It should not bring the package into the environment. Not to mention this doesn't even correctly install direnv as direnv requires additional steps for it to work https://github.com/direnv/direnv/blob/master/docs/hook.md#bash
