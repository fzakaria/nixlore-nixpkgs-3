From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeonsi card stuck at software rendering
Date: Thu, 14 Jan 2016 09:49:56 +0000
Message-ID: <12380.c171590242@nixpkgs.nixlore.dev>
In-Reply-To: <12380@nixpkgs.nixlore.dev>
References: <12380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12380#issuecomment-171590242
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenGL version is just 2.1 it should be > 3 for radeonsi on mesa 11.0.8. Additionally I think that the vendor string is X.Org for SW rendering, isn't it?
