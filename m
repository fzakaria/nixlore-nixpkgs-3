From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Wed, 04 Jan 2017 10:46:12 +0000
Message-ID: <21243.c270343530@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-270343530
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think being able to manage overlays by hand is a nice option for experts, probably not the mainstream one to advertise, I agree.

@teh, The file system API is the one which makes the overlays accessible to a large set of users, especially with a tool to manipulate these overlays from a command line.

@domenkozar, Do you have any native English speaker in mind who could do the review of the documentation?
