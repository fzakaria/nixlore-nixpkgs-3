From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Thu, 11 Apr 2019 18:06:07 +0000
Message-ID: <22760.c482230610@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-482230610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default libGL that everyone should link against is just a glvnd stub now.
