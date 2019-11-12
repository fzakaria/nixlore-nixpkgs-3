From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add QA documentation
Date: Tue, 12 Nov 2019 17:00:06 +0000
Message-ID: <73296.c552986364@nixpkgs.nixlore.dev>
In-Reply-To: <73296@nixpkgs.nixlore.dev>
References: <73296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73296#issuecomment-552986364
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. Maybe I should add this as well, we usually prefer to merge rustc updates to staging.

Thanks, we should be doing this always. I can recall at least two occasions where this has taken up my time because there were urgent failures on master because of a rustc update. When it's on staging it isn't as urgent and we can fix it during its workflow.
