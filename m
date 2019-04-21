From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake won't start on NixOS 19.03
Date: Sun, 21 Apr 2019 16:15:02 +0000
Message-ID: <59930.c485263768@nixpkgs.nixlore.dev>
In-Reply-To: <59930@nixpkgs.nixlore.dev>
References: <59930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59930#issuecomment-485263768
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks! Setting `strictDeps=false` fixes the problem.
