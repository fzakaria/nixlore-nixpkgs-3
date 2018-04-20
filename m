From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Fri, 20 Apr 2018 07:50:26 +0000
Message-ID: <39195.c383013571@nixpkgs.nixlore.dev>
In-Reply-To: <39195@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#issuecomment-383013571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39195&attempt_id=9d9c67a1-26f1-478c-8c59-931d7fb41897)

Attempted: vdirsyncer

Partial log (click to expand)
```
  /nix/store/9cj1v7gmlvxs17qnfnhz2cy5lawiqk1k-python3.6-hypothesis-3.45.2/lib/python3.6/site-packages/hypothesis/core.py:1001: HypothesisDeprecationWarning: In future derandomize will imply database=None, but your test is currently using examples from the database. To get the future behaviour, update your settings to include database=None.
    state.run()

tests/unit/utils/test_vobject.py::test_replace_uid[BEGIN:VCARD\nVERSION:3.0\nFN:Cyrus Daboo\nN:Daboo;Cyrus;;;\nADR;TYPE=POSTAL:;2822 Email HQ;Suite 2821;RFCVille;PA;15213;USA\nEMAIL;TYPE=PREF:cyrus@example.com\nNICKNAME:me\nNOTE:Example VCard.\nORG:Self Employed\nTEL;TYPE=VOICE:412 605 0499\nTEL;TYPE=FAX:412 605 0705\nURL;VALUE=URI:http://www.example.com\nX-SOMETHING:{r}\nUID:{uid}\nEND:VCARD]
  /nix/store/9cj1v7gmlvxs17qnfnhz2cy5lawiqk1k-python3.6-hypothesis-3.45.2/lib/python3.6/site-packages/hypothesis/core.py:1001: HypothesisDeprecationWarning: In future derandomize will imply database=None, but your test is currently using examples from the database. To get the future behaviour, update your settings to include database=None.
    state.run()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============ 373 passed, 113 skipped, 4 warnings in 131.40 seconds =============
/nix/store/pxzi66za8pkq701vgxyvv0b8x4znlp7c-vdirsyncer-0.17.0a1
```
