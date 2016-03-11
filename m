From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 49.0.2626.75 -> 50.0.2661.26 for CVE-2016-1643 CVE-2016-1644 CVE-2016-1645
Date: Fri, 11 Mar 2016 13:35:00 +0000
Message-ID: <13821.c195364566@nixpkgs.nixlore.dev>
In-Reply-To: <13821@nixpkgs.nixlore.dev>
References: <13821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13821#issuecomment-195364566
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the syntax errors?

```
Compiling ./mojo/public/tools/bindings/generators/run_cpp_generator.py ...
  File "./mojo/public/tools/bindings/generators/run_cpp_generator.py", line 13
    from mojom.generate.data
                           ^
SyntaxError: invalid syntax
```
