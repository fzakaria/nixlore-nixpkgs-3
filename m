From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restya-board: 0.6 -> 0.6.6
Date: Fri, 02 Nov 2018 16:27:08 +0000
Message-ID: <49618.c435436090@nixpkgs.nixlore.dev>
In-Reply-To: <49618@nixpkgs.nixlore.dev>
References: <49618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49618#issuecomment-435436090
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp I agree, but we should probably ensure we have a migration in the service in place before upgrading the package? Otherwise it might break someone's set up.
