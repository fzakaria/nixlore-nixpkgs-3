From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Sat, 07 Mar 2020 07:32:25 +0000
Message-ID: <18185.c596057367@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-596057367
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PEP is about the executable and it has been like this for years in Nixpkgs (Python refers to 2 and 3 but if both present 3 takes precedence). It's also a relatively unimportant issue for us.

Anyway, there are not many Python 2 applications left and we as a project do not have project milestones, but our members may have.
