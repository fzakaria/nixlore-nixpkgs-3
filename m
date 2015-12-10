From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goPackages.json2csv: init at d82e60e6dc2a7d3bcf15314d1ecbebeffaacf0c6
Date: Thu, 10 Dec 2015 22:31:06 +0000
Message-ID: <11617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11617
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-env --file $NIXPKGS -iA goPackages.json2csv 
installing ‘go1.5-json2csv-d82e60e’

% json2csv --help
Usage of json2csv:
  -d string
        delimiter used for output values (default ",")
  -i string
        /path/to/input.json (optional; default is stdin)
  -k value
        fields to output (default [])
  -o string
        /path/to/output.json (optional; default is stdout)
  -p    prints header to output
  -v    verbose output (to stderr)
  -version
        print version string
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11617
base-commit: 8ec4b45dbd2992e78cec15361acff4cfa8395c6b
