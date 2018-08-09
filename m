From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift, localtime can't talk to geoclue
Date: Thu, 09 Aug 2018 13:30:19 +0000
Message-ID: <44725.c411757683@nixpkgs.nixlore.dev>
In-Reply-To: <44725@nixpkgs.nixlore.dev>
References: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725#issuecomment-411757683
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've tried so far:
- Updating geoclue to 2.4.11.
- Adding a service that runs the geoclue demo agent.

Neither of these seem to have helped at all. The agent just sits there saying 
```
Aug 09 14:29:28 clipper geoclue-agent-start[18778]: Geolocation service not in use
```
regardless, and everything still fails :(

I am using KDE, possibly there should be a location services agent associated with that, but I'm not sure where to find that.
