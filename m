From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] original stdenv modularization
Date: Mon, 08 Sep 2014 20:36:03 +0000
Message-ID: <4003.c54882964@nixpkgs.nixlore.dev>
In-Reply-To: <4003@nixpkgs.nixlore.dev>
References: <4003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4003#issuecomment-54882964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a fix for that. Thanks!

As we pass "-qq" to unzip, there was nothing unusual in the logs. It disquiets me that the errors didn't lead to termination, though.
