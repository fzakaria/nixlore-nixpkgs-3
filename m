From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Mon, 18 Feb 2019 08:14:01 +0000
Message-ID: <54525.c464629407@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-464629407
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#44047 is a lot more invasive and I for one simply don't know enough about Qt internals to be able to say anything remotely intelligent about the viability of that approach.

This PR (with the ```qt5.mkDerivation``` variant) will solve the first 3 out of the following 4.

- KDE applications in nixpkgs
- Qt applications in nixpkgs
- Qt applications out of tree 
- Binary Qt applications

Why don't we move ahead with this for now while working on #44047?
