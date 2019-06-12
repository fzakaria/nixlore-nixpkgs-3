From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go: 1.12.5->1.12.6, 1.11.10->1.11.11
Date: Wed, 12 Jun 2019 16:26:05 +0000
Message-ID: <63035.c501350843@nixpkgs.nixlore.dev>
In-Reply-To: <63035@nixpkgs.nixlore.dev>
References: <63035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63035#issuecomment-501350843
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs This is because @kalbasit changed the target branch to `staging` instead of `master`.
Any commit from `master` that was not already in `staging` went along for the ride.
