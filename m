From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Tue, 28 Apr 2015 09:47:46 +0000
Message-ID: <7586.c96992086@nixpkgs.nixlore.dev>
In-Reply-To: <7586@nixpkgs.nixlore.dev>
References: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586#issuecomment-96992086
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, and root does not need the faked user-agent :-/ . So the problem is persistent only for regular users, which includes nixbld users.
