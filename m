From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HomeAssistant fails to start if using dependencies
Date: Sat, 29 Feb 2020 15:04:39 +0000
Message-ID: <81222.c592954289@nixpkgs.nixlore.dev>
In-Reply-To: <81222@nixpkgs.nixlore.dev>
References: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222#issuecomment-592954289
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I see. So in essence if a component does not have dependencies specified it's just a placeholder. Why is this the case? Wouldn't it be better if the build failed if the component will not work at runtime, thus causing the entire server to not start?
