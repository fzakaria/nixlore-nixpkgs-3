From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Thu, 27 Jul 2017 10:55:26 +0000
Message-ID: <27646.c318329181@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-318329181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Got rid of that stuff, thank you! It was useful only for further possible invocations of tes3mp-deploy.sh by user. This overall doesn't fit nixpkgs way, instead user may just override this package.
