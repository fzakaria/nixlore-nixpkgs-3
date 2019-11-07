From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 07 Nov 2019 08:47:17 +0000
Message-ID: <72889.r313177784@nixpkgs.nixlore.dev>
In-Reply-To: <72889@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#pullrequestreview-313177784
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @aszlig and @Profpatsch for the reviews! I will now do the following:

1. Remove the systemd service from this PR as suggested by @Profpatsch.
2. Address your comments on the package declaration to get it into a mergeable state.
3. Create a second PR with just the systemd service and address your comments related to the service declaration there. I'll reply to your comments here and point to the changes I'll have made so you'll see that I will have addressed them.
