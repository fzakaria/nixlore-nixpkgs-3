From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_8: 4.8.1 -> 4.8.2
Date: Tue, 18 Oct 2016 23:23:50 +0000
Message-ID: <19649.c254667802@nixpkgs.nixlore.dev>
In-Reply-To: <19649@nixpkgs.nixlore.dev>
References: <19649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19649#issuecomment-254667802
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built all the changes between this and release-16.09, and every module which built on release-16.09 built with this change. Some failed on release-16.09 and with this change.

Sorry @NeQuissimus, let me clarify: I'm giving this a :+1: from me. I built all packages depending on your updates with your changes and without your changes. No additional modules were broken by this change, and no modules were fixed by this change. Same for https://github.com/NixOS/nixpkgs/pull/19648 and https://github.com/NixOS/nixpkgs/pull/19647.
