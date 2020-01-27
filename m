From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: init at 0.4
Date: Mon, 27 Jan 2020 22:52:58 +0000
Message-ID: <78226.r349031498@nixpkgs.nixlore.dev>
In-Reply-To: <78226@nixpkgs.nixlore.dev>
References: <78226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78226#pullrequestreview-349031498
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently I was wrong. It looks like the test harness for darwin is broken, but not the actual package. Let's just disable tests for darwin as I fell confident that they should work in most situations.
