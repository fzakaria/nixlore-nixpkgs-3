From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Fri, 03 Aug 2018 14:43:55 +0000
Message-ID: <43397.c410275693@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-410275693
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it better to have `version` as an argument to this function? Like `{ version ? "8.9.9" }`? Then it would be easy to build different versions, or my understanding of this is just off.
