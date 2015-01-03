From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Sat, 03 Jan 2015 13:26:06 +0000
Message-ID: <5542.c68594835@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-68594835
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal is not more invasive. Importing modules like in your approach is less declarative and probably more invasive. I think it's widely accepted that modules should not accept other arguments like that.
