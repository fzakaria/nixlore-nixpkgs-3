From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib fails to install for python27 due to collision
Date: Thu, 08 Mar 2018 06:41:24 +0000
Message-ID: <36368.c371395175@nixpkgs.nixlore.dev>
In-Reply-To: <36368@nixpkgs.nixlore.dev>
References: <36368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36368#issuecomment-371395175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are valid reasons for not ignoring collisions, such as preventing having duplicate packages or other files in a single environment.
