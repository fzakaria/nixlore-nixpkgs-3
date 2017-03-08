From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Don't remove the old paths yet as that can create migration pain
Date: Wed, 08 Mar 2017 15:05:59 +0000
Message-ID: <23641.c285065604@nixpkgs.nixlore.dev>
In-Reply-To: <23641@nixpkgs.nixlore.dev>
References: <23641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23641#issuecomment-285065604
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin that will not work I think because the wrappers check the dir from which they are being run.
