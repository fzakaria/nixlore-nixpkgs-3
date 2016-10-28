From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.patch: init at 1.16
Date: Fri, 28 Oct 2016 18:27:46 +0000
Message-ID: <19952.c256993720@nixpkgs.nixlore.dev>
In-Reply-To: <19952@nixpkgs.nixlore.dev>
References: <19952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19952#issuecomment-256993720
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh there are not tests in the archive. Adds `doCheck = false` flag.
Thanks for your advice with `fetchzip`. Additional `stripRoot = false` flag was needed.
