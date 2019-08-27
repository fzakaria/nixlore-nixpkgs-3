From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.3 -> 2.6.1
Date: Tue, 27 Aug 2019 12:20:26 +0000
Message-ID: <54582.c525275408@nixpkgs.nixlore.dev>
In-Reply-To: <54582@nixpkgs.nixlore.dev>
References: <54582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54582#issuecomment-525275408
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ruby_2_6 is already on 2.6.3 in unstable. 
The rubygems version 3.0.3 should already have the fix, but 3974254f6a20191b6b07621f6ea928be75dad121 and dfe7e42ff5844a4fe9901ce1be6125127085e044 are required to make use of our own rubygems. The rubygems included in ruby 2.6.3 still has the issue.
I could build mastodon successfully with https://github.com/petabyteboy/nixpkgs/commits/feature/ruby-testing.
