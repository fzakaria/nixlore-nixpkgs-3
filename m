From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mopidy-iris: init at 3.0.0
Date: Sun, 18 Jun 2017 23:08:41 +0000
Message-ID: <26518.c309309002@nixpkgs.nixlore.dev>
In-Reply-To: <26518@nixpkgs.nixlore.dev>
References: <26518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26518#issuecomment-309309002
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm... 2 builds pass and one fails after 49 min with 
```
The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over).

The job has been terminated
```
in the middle of qt compilation. Any way to fix this?
