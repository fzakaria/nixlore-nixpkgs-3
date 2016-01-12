From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: fetch source from actively maintained debian repo
Date: Tue, 12 Jan 2016 18:50:11 +0000
Message-ID: <12259.c171011214@nixpkgs.nixlore.dev>
In-Reply-To: <12259@nixpkgs.nixlore.dev>
References: <12259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12259#issuecomment-171011214
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, only the addition of pkgconfig was needed to detect the image library. I've reverted that line, `w3m-nox` should now work.
