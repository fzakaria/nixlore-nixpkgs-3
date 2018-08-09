From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: reduce rebuild impact [plan]
Date: Thu, 09 Aug 2018 19:26:25 +0000
Message-ID: <44831.c411869394@nixpkgs.nixlore.dev>
In-Reply-To: <44831@nixpkgs.nixlore.dev>
References: <44831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44831#issuecomment-411869394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might actually reduce the rebuild impact of a few other packages, too, as `glvnd` has much smaller closure than `mesa`.
