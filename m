From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Mon, 13 May 2019 16:10:48 +0000
Message-ID: <24844.c491887178@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491887178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would go as far as trying to propose an extension of sorts to the ELF spec once we have something that a) is not quadratic b) supports existing override mechanisms. @ambrop72's `DT_RUNPATH`-with-libname proposal fits both of those criteria and also seems not too invasive.
