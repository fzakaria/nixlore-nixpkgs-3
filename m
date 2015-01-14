From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix fetchFromGithub to work with revs that contain '/'
Date: Wed, 14 Jan 2015 16:19:49 +0000
Message-ID: <5769.c69942289@nixpkgs.nixlore.dev>
In-Reply-To: <5769@nixpkgs.nixlore.dev>
References: <5769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5769#issuecomment-69942289
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I would do this here. Many projects are already working as is, so I think it's better to handle the case project by project.
