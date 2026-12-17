From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Thu, 17 Dec 2026 14:50:24 +0000
Message-ID: <560244.c7809793665@nixpkgs.nixlore.dev>
In-Reply-To: <560244@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#issuecomment-7809793665
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to keep the url verbatim from the download page if possible. It is used to calculate the hash in the update script, and I'm not confident that they will not change anything about the url in future versions. By taking the url directly from the page we should be more resistant to that.

Will apply the remaining suggestions
