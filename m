From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: init at 1.1.1
Date: Thu, 24 Mar 2016 09:49:32 +0000
Message-ID: <14093.c200760716@nixpkgs.nixlore.dev>
In-Reply-To: <14093@nixpkgs.nixlore.dev>
References: <14093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14093#issuecomment-200760716
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm not sure whether such an issue would be acknowledged, as ~~bugwarrior~~ bugseverywhere seems to be a dead project (last commit upstream was 2012 as far as I can remember).

I'm adding the package after I got some mail from the mailinglist telling me that the development is dead, though the existing source code works well. Maybe we should mark this in the package?

I added the `doCheck = false;` though.
