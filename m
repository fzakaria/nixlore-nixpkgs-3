From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 02 May 2019 10:21:47 +0000
Message-ID: <60646.c488622554@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#issuecomment-488622554
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ documentation regarding testing efforts wouldn't belong in the manual. Using this PR thread would be a sufficient place in my opinion. You could create a checkbox list of test scenarios and mark them as complete as people (yourself included) report back on this PR thread with what their test case is, how/when they ran it, and maybe some details relevant to showing how the test case worked/why the test case is positive evidence/what overall aspect is being tested. Just leave it up to the individual testing to write their report here and if anyone has more questions about the testing that occurred they could ask for clarification.

I might try to write up some examples of test cases I'd like to see in the apache scenario for reference/example when I get a chance.

NOTE: One more time I'd like to clarify that I have almost zero experience with `nginx` so I'm not sure if I'm going completely overboard here :smile: If we were talking about `apacheHttpd` then I know all this effort would be justified and I assume the same is try for `nginx` as this is at least the third time I've mentioned I feel thorough testing is required and no one has disagreed. If anyone knows better and can show proof that running `nginx` as non root is standard enough and I'm going overboard please feel free to say now.
