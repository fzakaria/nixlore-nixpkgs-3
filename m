From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd-enroll can't use fprintd.conf
Date: Thu, 08 Nov 2018 13:35:19 +0000
Message-ID: <49872.c436995417@nixpkgs.nixlore.dev>
In-Reply-To: <49872@nixpkgs.nixlore.dev>
References: <49872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49872#issuecomment-436995417
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that the service dies. @Vskilet can you share the output of `systemctl status fprintd`?
