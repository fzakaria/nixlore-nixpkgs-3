From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwntools is broken
Date: Wed, 30 Oct 2019 02:25:37 +0000
Message-ID: <72172.c547711083@nixpkgs.nixlore.dev>
In-Reply-To: <72172@nixpkgs.nixlore.dev>
References: <72172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72172#issuecomment-547711083
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue https://github.com/Gallopsled/pwntools/issues/1189, reverting pyelftools to 0.24 does in fact fix it. 

Seeing as this has been an issue for a year, not sure how quickly they will fix it
