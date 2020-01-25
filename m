From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: Fix plugin url and hash
Date: Sat, 25 Jan 2020 14:18:19 +0000
Message-ID: <78257.c578409897@nixpkgs.nixlore.dev>
In-Reply-To: <78257@nixpkgs.nixlore.dev>
References: <78257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78257#issuecomment-578409897
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks -- you're right!  That's because I'd reverted the commit from #76128.  I'd assumed I'd get a git conflict when the right fix for that came along, but turns out it touched different parts of the file.
