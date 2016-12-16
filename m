From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fmod broken
Date: Fri, 16 Dec 2016 15:39:12 +0000
Message-ID: <21154.c267621357@nixpkgs.nixlore.dev>
In-Reply-To: <21154@nixpkgs.nixlore.dev>
References: <21154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21154#issuecomment-267621357
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing we can do I believe is to change `fetchurl` to `requireFile` with an explanation of how one can get fmod libraries nowadays. Maybe try mailing their support describing the situation and asking for a permalink?
