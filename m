From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 15:20:30 +0000
Message-ID: <61146.r235117761@nixpkgs.nixlore.dev>
In-Reply-To: <61146@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#pullrequestreview-235117761
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can also encode the requirement for Python 3.3+ with:

```
disabled = !(pythonAtLeast "3.3");
```
