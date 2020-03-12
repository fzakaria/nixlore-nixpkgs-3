From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform_0_12 crashes on macos 10.14.6 mojave
Date: Thu, 12 Mar 2020 19:40:38 +0000
Message-ID: <82423.c598379147@nixpkgs.nixlore.dev>
In-Reply-To: <82423@nixpkgs.nixlore.dev>
References: <82423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82423#issuecomment-598379147
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream issue https://github.com/hashicorp/terraform/issues/24287
would you mind creating a PR with your patch but with `buildGo113Package`?
