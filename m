From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile server v4
Date: Mon, 22 Dec 2014 15:10:51 +0000
Message-ID: <5395.c67847202@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395#issuecomment-67847202
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach you describe would work, I don't think there need to
be packages for each component separately. Just put everything together and
let the installer figure it out. The upgrade scripts don't take custom
paths?

On Mon, Dec 22, 2014, 4:02 PM Matej Cotman notifications@github.com wrote:

> at the end, I think the Docker seems much more attractive for Seafile
> server.
> Right now I do not have that much time to continue, should I close the
> pull request or someone else would like a challenge?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5395#issuecomment-67846174.
