From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 06 Nov 2024 14:55:44 +0000
Message-ID: <68489.c2459970569@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2459970569
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jasper-Ben `services.tzupdate.enable = true` seems to work for me. I'm on the following commits:

![image](https://github.com/user-attachments/assets/c5ffac8d-568b-438b-b336-38aefa9e5ae0)
