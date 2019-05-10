From: "rexim" <rexim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Fri, 10 May 2019 22:46:32 +0000
Message-ID: <60747.c491450620@nixpkgs.nixlore.dev>
In-Reply-To: <60747@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#issuecomment-491450620
X-GitHub-Login: rexim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I hope I addressed most of the concerns. However there is one more thing. I recenly learned that the version in tag `2.0.4` is very old and the most relevant changes are in the `nightly` branch. So the application has kind of a rolling release nature. I changed the `version` to `2.0.4-nightly` and rev to the latest in `nightly` and will periodically bump it when enough changes in `nightly` are accumulated. Is that an appropriate way of maintaining packages in nixpkgs?
