From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: Remove old versions
Date: Fri, 15 Nov 2019 10:13:42 +0000
Message-ID: <70207.c554300031@nixpkgs.nixlore.dev>
In-Reply-To: <70207@nixpkgs.nixlore.dev>
References: <70207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70207#issuecomment-554300031
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[From upstream](https://cwiki.apache.org/confluence/display/KAFKA/Time+Based+Release+Plan):

> What Is Our EOL Policy?
> 
> Given 3 releases a year and the fact that no one upgrades three times a year, we propose making sure (by testing!) that rolling upgrade can be done from each release in the past year (i.e. last 3 releases) to the latest version.
> 
> We will also attempt, as a community to do bugfix releases as needed for the last 3 releases.

Given the release dates of all these old versions, they should indeed be EOL.

@NeQuissimus maybe it needs a mention in 20.03 release note with a link to upstream documentation regarding upgrades ?
http://kafka.apache.org/23/documentation.html#upgrade
