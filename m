From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate resume no longer works
Date: Wed, 10 Dec 2014 09:42:50 +0000
Message-ID: <5219.c66426341@nixpkgs.nixlore.dev>
In-Reply-To: <5219@nixpkgs.nixlore.dev>
References: <5219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5219#issuecomment-66426341
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I always used setting `resumeDevice = "8:6";` (my swap partition). Perhaps that style stopped working for some reason, and one should no longer set the option. I'll try that.
