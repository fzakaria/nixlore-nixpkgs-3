From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: 7.8.15 -> 8.0.1
Date: Tue, 02 Oct 2018 16:15:46 +0000
Message-ID: <46564.c426335693@nixpkgs.nixlore.dev>
In-Reply-To: <46564@nixpkgs.nixlore.dev>
References: <46564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46564#issuecomment-426335693
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. And I've also understood that it's not ok to have an alias like `nikola = Nikola`, but is that so even in this case when it would keep the backwards compatibility while still providing the normalized name everyone should be expecting? I'm not comfortable breaking the backwards compatibility myself unless there's some consensus that the breaking should be done.
