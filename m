From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:50:56 +0000
Message-ID: <520196.c7732336418@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#issuecomment-7732336418
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215105056.kU7Xtq11odp2BmmZ7qb6u0sIsuJ5EZbK15tcHUrM8B8@z>

> #560364 may be a preferable solution

I’ve taken a look at it. It looks old-fashioned. As a general rule, I only use `fetchPypi` when there’s no other option. Otherwise, I always package directly from the Git repository.
