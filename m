From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New OpenSSL vulnerabilities
Date: Fri, 08 Aug 2014 07:50:27 +0000
Message-ID: <3485.c51572978@nixpkgs.nixlore.dev>
In-Reply-To: <3485@nixpkgs.nixlore.dev>
References: <3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3485#issuecomment-51572978
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, I'm pretty sure that `master` _can_ do it just as well as `staging`. The difference is just that `staging` isn't visible to the average user, so we can batch changes behind the scenes that would otherwise cause users to re-download their entire installation several times over.
