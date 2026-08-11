From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 14:54:54 +0000
Message-ID: <421765.c5254836820@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#issuecomment-5254836820
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811145454.vbid9DVRPfTRC9UTP-q2f0iVXE81HRWAU9rJ_H0-u_Y@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421765`
Commit: `72e8178e9252c34eb14618374243fabf113b1c10`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.control
- python314Packages.control

  :white_check_mark: 2 packages built:

- python313Packages.slycot
- python314Packages.slycot

---

python313Packages.control
<pre>SKIPPED [4] control/tests/timeresp_test.py:437: test system does not settle
SKIPPED [3] control/tests/timeresp_test.py:929: No continuous forced_response without time vector.
SKIPPED [1] control/tests/timeresp_test.py:1239: pandas not installed
SKIPPED [1] control/tests/xferfcn_test.py:88: outdated test
SKIPPED [2] control/tests/xferfcn_test.py:1042: .__matmul__ not implemented
XFAIL control/tests/flatsys_test.py::TestFlatSys::test_kinematic_car[basis3] - system is open loop unstable =&gt; errors can build
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-None-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-zero-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-5-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-3-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-5-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/statefbk_test.py::TestStatefbk::testLQR_warning - warning not implemented
XFAIL control/tests/statefbk_test.py::TestStatefbk::testDLQR_warning - warning not implemented
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[None] - tf2ss SLICOT bug
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[slycot] - tf2ss SLICOT bug
XPASS control/tests/nyquist_test.py::test_nyquist_legacy - updated code avoids warning
FAILED control/tests/ctrlplot_test.py::test_pole_zero_subplots - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED control/tests/nyquist_test.py::test_nyquist_basic - assert 11 == 2
= 2 failed, 4312 passed, 31 skipped, 11 xfailed, 1 xpassed, 5663 warnings in 85.61s (0:01:25) =</pre>

python314Packages.control
<pre>SKIPPED [4] control/tests/timeresp_test.py:437: test system does not settle
SKIPPED [3] control/tests/timeresp_test.py:929: No continuous forced_response without time vector.
SKIPPED [1] control/tests/timeresp_test.py:1239: pandas not installed
SKIPPED [1] control/tests/xferfcn_test.py:88: outdated test
SKIPPED [2] control/tests/xferfcn_test.py:1042: .__matmul__ not implemented
XFAIL control/tests/flatsys_test.py::TestFlatSys::test_kinematic_car[basis3] - system is open loop unstable =&gt; errors can build
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-None-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-zero-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-5-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-3-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-5-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/statefbk_test.py::TestStatefbk::testLQR_warning - warning not implemented
XFAIL control/tests/statefbk_test.py::TestStatefbk::testDLQR_warning - warning not implemented
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[None] - tf2ss SLICOT bug
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[slycot] - tf2ss SLICOT bug
XPASS control/tests/nyquist_test.py::test_nyquist_legacy - updated code avoids warning
FAILED control/tests/ctrlplot_test.py::test_pole_zero_subplots - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED control/tests/nyquist_test.py::test_nyquist_basic - assert 11 == 2
= 2 failed, 4312 passed, 31 skipped, 11 xfailed, 1 xpassed, 5663 warnings in 86.36s (0:01:26) =</pre>
