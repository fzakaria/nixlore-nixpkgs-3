From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usability: django, pytest-pythonpath; unhelpful test-time dependency management
Date: Sun, 10 Mar 2019 17:44:36 +0000
Message-ID: <57265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57265
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to do with this but I feel like I should at least put it somewhere;

It's possible to waste a lot of time trying to figure out when packaging something, and not intimately familiar with the stuff, why django tests fail with some weird ImportErrors when a project uses pytest-pythonpath.

I ran into this for packaging cuckoo sandbox: https://github.com/cuckoosandbox/cuckoo/issues/2676

I'm not sure what to do about this, but at the least, it's not helpful if packages don't warn about missing 
dependencies. So maybe it should be documented to check extra carefully about missing test infrastructure dependencies, because pytest will not warn you if you're missing any pytest plugins.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57265
