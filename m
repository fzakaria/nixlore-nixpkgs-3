From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Thu, 18 Oct 2018 11:15:06 +0000
Message-ID: <48643.c430969952@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#issuecomment-430969952
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dywedir thank you for review! I've removed `unpackPhase` and added some code to clean up `RPATH`. Though I think that `RPATH` clean up is quite complicated now and I would be glad to simplify it but I don't know how.
