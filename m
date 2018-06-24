From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark more unfree licenses as unfree.
Date: Sun, 24 Jun 2018 16:47:00 +0000
Message-ID: <42531.c399770087@nixpkgs.nixlore.dev>
In-Reply-To: <42531@nixpkgs.nixlore.dev>
References: <42531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42531#issuecomment-399770087
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bear in mind that this might break (more than) a few packages, because of transitive dependencies that are now unfree.
