From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Wed, 15 Apr 2020 12:59:21 +0000
Message-ID: <83537.r393746816@nixpkgs.nixlore.dev>
In-Reply-To: <83537@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#pullrequestreview-393746816
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks much cleaner now!

It shouldn't be fixed output though. Fixed output is a tool that should only be used when needed, as it has many downsides (as you noted yourself). It isn't needed in this case.
