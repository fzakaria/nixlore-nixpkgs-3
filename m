From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Tue, 29 Nov 2016 08:38:45 +0000
Message-ID: <20607.c263508884@nixpkgs.nixlore.dev>
In-Reply-To: <20607@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#issuecomment-263508884
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now it builds but the tests do not run successfully... But I guess we can investigate a bit further now.

**I also updates the package to latest master of the upstream repo, because master contains some changes to the build setup which make packaging a lot easier (IMHO). Also, the 0.6 release is old (2015) - I will update this package to a new release as soon as there is one and then follow the normal releases**

If you're all okay with that.
